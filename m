From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Mon, 25 Aug 2025 10:21:59 +0000
Message-ID: <436449.c3219684240@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#issuecomment-3219684240
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 I think we should do this manually because we might an alternative solution to fix the current pygls build issue. Bumping to alpha is a bit last resort :x
> 
> I need to investigate more on the `lsp-protocol` dep, which is why the pr is draft

Current issue is due to incompatibility with new `lsprotocol` version landed ca. 2 weeks ago, you might want to override its version and hope nothing more breaks though I believe that mentioned alpha revision is stable enough.
