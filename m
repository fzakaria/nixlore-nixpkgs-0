From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.anonymizer: 3.2.3 -> 3.3.2
Date: Thu, 29 Oct 2026 07:40:38 +0000
Message-ID: <580282.c6490909522@nixpkgs.nixlore.dev>
In-Reply-To: <580282@nixpkgs.nixlore.dev>
References: <580282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580282#issuecomment-6490909522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major security update:

CVE-2026-110181 : Masked roles read the authentic data through SQL functions with a SQL-standard body
CVE-2026-105615 : Masked roles can read pg_stats (Thanks to Ilya Staroverov)
CVE-2026-105616 : The secret salt is readable in pg_db_role_setting (Thanks to Ilya Staroverov)
CVE-2026-110183 : After the static masking, pg_stats keeps the authentic values of the masked columns (Thanks to Ilya Staroverov)
CVE-2026-105619 : Masking rules are not applied through security_invoker views (Thanks to Ilya Staroverov)
CVE-2026-105618 : Dynamic masking does not work on inherited tables (Thanks to Ilya Staroverov)
CVE-2026-110182 : anon.partial() and anon.partial_email() can leak data
CVE-2026-105617 : Cached plans bypass transparent dynamic masking (Thanks to Ilya Staroverov)
CVE-2026-105620 : Unauthorized access via subqueries (Thanks to Ilya Staroverov)
CVE-2026-105612 : Data-modifying CTEs bypass the read-only restriction (Thanks to Ilya Staroverov)
CVE-2026-105614 : Unbounded memory allocation (DoS) in image functions (Thanks to Alexander Kukushkin)
CVE-2026-105613 : DoS in range-based dummy functions (Thanks to Alexander Kukushkin)
