From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cgit: nixos-rebuild throwing error: expected a Boolean but found null: null
Date: Sun, 11 Jan 2026 19:08:43 +0000
Message-ID: <478320.c3735468826@nixpkgs.nixlore.dev>
In-Reply-To: <478320@nixpkgs.nixlore.dev>
References: <478320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478320#issuecomment-3735468826
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind.  This is just https://github.com/NixOS/nixpkgs/pull/475112 biting me in the ass.  Setting the newly added ```services.cgit.<name>.gitHttpBackend.checkExportOkFiles``` to false got me back in business.  Sorry for the noise.
