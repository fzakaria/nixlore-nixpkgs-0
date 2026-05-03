From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shrikhand: use installFonts
Date: Sun, 03 May 2026 09:39:05 +0000
Message-ID: <515692.c4365870635@nixpkgs.nixlore.dev>
In-Reply-To: <515692@nixpkgs.nixlore.dev>
References: <515692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515692#issuecomment-4365870635
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a good change since it makes the build instructions a lot more complicated and weird. I'd either keep things as is or if you *want* to use `installFonts`, fetch the entire repository so it unpacks properly. This would also allow building the font from scratch down the line if we want to.
