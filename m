From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace mosh with mosh-go
Date: Sat, 19 Sep 2026 22:02:15 +0000
Message-ID: <522248.c5745617412@nixpkgs.nixlore.dev>
In-Reply-To: <522248@nixpkgs.nixlore.dev>
References: <522248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522248#issuecomment-5745617412
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mosh is a security critical application, and upstream has stated the reason for slow releases is to ensure security is not compromised. Additionally, the proposed `mosh-go` alternative only has one contributor, hasn't been through the same rigorous audits, and appears abandoned a month after its initial creation. I don't imagine many users would be happy if Mosh was silently replaced with this, and in its current state, I don't think `mosh-go` even fits the criteria of being ready for general use.
