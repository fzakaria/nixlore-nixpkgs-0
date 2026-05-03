From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanidmWithSecretProvisioning_1_9: Missing parameter '--from-environment'
Date: Sun, 03 May 2026 11:57:58 +0000
Message-ID: <515696.c4366113018@nixpkgs.nixlore.dev>
In-Reply-To: <515696@nixpkgs.nixlore.dev>
References: <515696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515696#issuecomment-4366113018
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah got it now. The option does exist, but it is only available under the new scripting subcommand for machine readable output. Beginning with 1.9 the correct invocation is `kanidmd scripting recover-account ...` and not `kanidmd recover-account`. But when I made that update I did add that to the module:

https://github.com/NixOS/nixpkgs/blob/15f4ee454b1dce334612fa6843b3e05cf546efab/nixos/modules/services/security/kanidm.nix#L154-L165

Are you by any chance using an outdated module?
