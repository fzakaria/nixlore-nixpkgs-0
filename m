From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyLoad: Incomplete Fix for CVE-2026-33509 -storage_folder Bypass via Session Directory
Date: Mon, 01 Jun 2026 07:31:18 +0000
Message-ID: <526352.c4590444854@nixpkgs.nixlore.dev>
In-Reply-To: <526352@nixpkgs.nixlore.dev>
References: <526352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526352#issuecomment-4590444854
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. The delay against `master` has been a [known issue](https://github.com/NixOS/nix-security-tracker/issues/864) for a long time, please again excuse the persistent noise and thank you for your patience. I investigated last week how to solve the problem in a way that doesn't produce even more problems (unfortunately it's not as simple as "just evaluate the other branch"), and should have something ready this week.
