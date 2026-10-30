From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boundary vulnerable to server-side request forgery in Vault credential store
Date: Fri, 30 Oct 2026 12:30:14 +0000
Message-ID: <580845.c6522886389@nixpkgs.nixlore.dev>
In-Reply-To: <580845@nixpkgs.nixlore.dev>
References: <580845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580845#issuecomment-6522886389
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.., I'm not sure we could fix this with boundary being archived and patches not being released anymore. I guess we should mark boundary as insecure linking to this cve, and then maybe in the next nixos release it gets removed. @06kellyjac ?
