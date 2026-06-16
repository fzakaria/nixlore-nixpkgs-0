From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-web: 26.05 -> 26.06
Date: Tue, 16 Jun 2026 14:13:07 +0000
Message-ID: <532320.c4719704868@nixpkgs.nixlore.dev>
In-Reply-To: <532320@nixpkgs.nixlore.dev>
References: <532320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532320#issuecomment-4719704868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not super happy about patching go.sum files. Please submit a follow-up to remove this on staging (backport to staging-next-26.05), where we have a newer libheif iirc.
