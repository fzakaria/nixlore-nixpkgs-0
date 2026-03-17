From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: fix "error while reading yaml file"
Date: Tue, 17 Mar 2026 20:05:07 +0000
Message-ID: <500515.c4077685824@nixpkgs.nixlore.dev>
In-Reply-To: <500515@nixpkgs.nixlore.dev>
References: <500515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500515#issuecomment-4077685824
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj I would like to test it when I have some free time (might not be very soon unfortunately).

However, unless my situation is unique in some way, `services.crowdsec-firewall-bouncer` is broken on master right now. I think that's a pretty serious problem, especially considering that crowdsec is a security feature, so I think the fix is needed anyway.
