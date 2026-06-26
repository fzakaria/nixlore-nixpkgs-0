From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 26 Jun 2026 16:06:54 +0000
Message-ID: <535695.c4811279289@nixpkgs.nixlore.dev>
In-Reply-To: <535695@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#issuecomment-4811279289
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm maybe feeling unsure about this having notion on distinct service managers, as i'm inclined to consider this as the territory of the consuming environment. if not, i wonder to what extent we might see other stuff creep in that's mostly useful to a single consuming environment. to maybe phrase it differently: would one applications really support notifications by one service manager yet not by another?

edit: on jitsi i now received explanation on services not necessarily supporting specific notification protocols, so now this makes sense to me
