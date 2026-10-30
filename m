From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Fri, 30 Oct 2026 16:25:39 +0000
Message-ID: <520162.c6527787276@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-6527787276
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That dialog is the XDG remote desktop portal. k900 has argued that, since xwayland correctly uses this for XTEST requests, extest is no longer needed. I agree with you that extest is a reasonable alternative to keep around in order to avoid the prompt every single time, especially given that steam only needs to virtualize input and not do anything else that remote desktop enables. However, the portal is reliable and technically more correct. The matter of the repeated prompt is likely something to bring up with compositors (or maybe xdg if it needs to be a portal feature rather than a compositor one).

Ultimately I'm on the side of not removing things, especially when the alternative, while technically more correct, is also more than a little wonky.

Hopefully multilib support won't be required by steam for much longer and we can ultimately remove this option.
