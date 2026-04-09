From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.autosuspend: Sometimes inserts space between every character in ExternalCommand check
Date: Thu, 09 Apr 2026 05:48:38 +0000
Message-ID: <508029.c4211739100@nixpkgs.nixlore.dev>
In-Reply-To: <508029@nixpkgs.nixlore.dev>
References: <508029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508029#issuecomment-4211739100
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MadCatterDev My first impression, judging from `raise SevereCheckError(f"Command '{' '.join(error.cmd)}' does not exist")`, is that the spaces between each character only occur in the error message. So I think your issue is actually that the command is, indeed, not found.
