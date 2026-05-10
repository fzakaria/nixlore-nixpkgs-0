From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Sun, 10 May 2026 19:13:43 +0000
Message-ID: <510027.c4416109198@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#issuecomment-4416109198
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah sorry, I was able to get a PR merged into emissary that lets us have a single binary with both webui and the native UI installed. However, that fix probably won't be availible until the next 0.4.1 or 0.5.0 release, So I was planning on waiting for that to drop then add the nixos modules after that. Although one alternative would just be to disable the Native UI, add the options now, and enable it after the patch drops

i'd merge this without waiting (after you rebase & squash) since it fixes a bug critical to the function of the application. if you need help with squashing (explanation, etc.) feel free to ask :)
