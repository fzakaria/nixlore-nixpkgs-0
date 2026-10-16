From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Fri, 16 Oct 2026 05:29:03 +0000
Message-ID: <573009.r5543443826@nixpkgs.nixlore.dev>
In-Reply-To: <573009@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#pullrequestreview-5543443826
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! 🎉 

> I would suggest once this is in that we remove the non-ngx package and re-point the module at this one. I can tackle that if you agree.

I'd actually prefer to keep it for a while. The project isn't "officially" abandoned or archived, so I'm a bit hesitant to fully move nixpkgs to a fork. Don't get me wrong, I think it's great that someone picked up and continues to develop pinchflat as -ngx. Unfortunately right now though, that's just a single person, making a lot of heavily LLM-assisted changes, some of which might count as a bit questionable. So I can definitely see some people wanting to stay on -legacy for a while.

I'd be completely OK with making -ngx the module default though!

Speaking of fast progress, there's been a release about 14 hours ago 😆

Reviewed-by: charludo <charludo@users.noreply.github.com>
