From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Tue, 13 Oct 2026 17:32:05 +0000
Message-ID: <573565.c6151379204@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-6151379204
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind explaining the rationale why you think we should set the SONAME?
Are there packages currently failing to properly use sqlite because of the missing SONAME?
