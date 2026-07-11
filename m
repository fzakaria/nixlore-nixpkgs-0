From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-devedition-unwrapped
Date: Sat, 11 Jul 2026 04:37:52 +0000
Message-ID: <540364.c4942445018@nixpkgs.nixlore.dev>
In-Reply-To: <540364@nixpkgs.nixlore.dev>
References: <540364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540364#issuecomment-4942445018
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is https://github.com/mozilla/cbindgen/issues/1165. Seems to have been caused by #531195. Updating firefox-devedition to 153.0b11 may fix the build (I'm seeing a different issue with that involving the linker not finding `FREEBL_GetVector`) but @mweinelt, do we want to also adjust the version range for the new compat patch?
