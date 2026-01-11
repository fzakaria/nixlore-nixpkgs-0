From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 11 Jan 2026 00:40:22 +0000
Message-ID: <449939.c3733760476@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3733760476
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that went... smooth. More or less. Secure-boot and tpm for luks-unlock are back in place and nixos is back alive. Some smaller issues with the bios gpu driver init are to be solved... 

However the update didn't change anything related to this issue. Just tried updating to 6.18.4, with the same silent result. At least I've seen some more options now that I can test, related to uefi and tpm...
