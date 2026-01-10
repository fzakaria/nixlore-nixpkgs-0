From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/traccar: traccar settings serializer does not properly escape stuff for the XML
Date: Sat, 10 Jan 2026 09:21:26 +0000
Message-ID: <477548.c3732242619@nixpkgs.nixlore.dev>
In-Reply-To: <477548@nixpkgs.nixlore.dev>
References: <477548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477548#issuecomment-3732242619
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for bringing that up.
Until I look into it, you may resolve your immediate issue with escaping. 

Nix will perform variable substitution on `$FactoryArg`, hence it disappears. Escaping it with a backslash  (`\$FactoryArg`) will prevent substitution.
