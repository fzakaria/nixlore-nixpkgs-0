From: "moseb57" <moseb57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Sun, 02 Aug 2026 21:27:41 +0000
Message-ID: <547568.c5160420317@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-5160420317
X-GitHub-Login: moseb57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

render bug here too 
gfx.webrender.compositor = false
gfx.webrender.compositor.fore-enabled = false
firefox 153.0.1 and 153.0.0 
nvidia-open  595.71.05-7.1.4 and 595.71.05-7.1.5  

no bug on firefox 152 
no bug on firefox 153 on nvidia 595.71.05-7.1.3

nixos 26.05
