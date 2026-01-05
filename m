From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Mon, 05 Jan 2026 13:44:58 +0000
Message-ID: <476593.c3710483220@nixpkgs.nixlore.dev>
In-Reply-To: <476593@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#issuecomment-3710483220
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this so it no longer needs a custom module list.  It did require a couple of new module options to disable some unconditional systemd/pam stuff.  It would be nice to know if there's any appetite for accepting that sort of change.  I'll finish updating this so that it shows how to build a cygwin tarball with the regular nixos/.
