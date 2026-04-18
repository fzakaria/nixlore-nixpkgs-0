From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.libluv: fix build
Date: Sat, 18 Apr 2026 07:28:28 +0000
Message-ID: <510964.c4273125490@nixpkgs.nixlore.dev>
In-Reply-To: <510964@nixpkgs.nixlore.dev>
References: <510964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510964#issuecomment-4273125490
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It harversts the names from the commit messages (part before `:`). But you can add `.passthru.tests` containing anything, so it will be noted by both CI and the updater bot.

Right. I copy-pasted the name from #500404. But **r-ryantm** thinks he's updating libluv, not luv, even though they share the `src`. I'll add a luv to tests in libluv to force it build both packages no matter what the name. Thanks.
