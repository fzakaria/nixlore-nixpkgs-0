From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 17:53:54 +0000
Message-ID: <510948.c4270157767@nixpkgs.nixlore.dev>
In-Reply-To: <510948@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#issuecomment-4270157767
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not believe this is a proper approach. It clones the Git repository of each plugin
>Anyway, if we want to do it, it must be done through API 

Yeah, that's fair... that's why the original PR had the limitation. I think after seeing how few were wrong in the final updated tags, I'm not in a rush for this hack just to get more accurate tags.
