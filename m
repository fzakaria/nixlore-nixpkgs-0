From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Wed, 08 Apr 2026 17:50:16 +0000
Message-ID: <506952.c4208313430@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#issuecomment-4208313430
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, currently it's just overridden.

I'm just worried we remove more than we should and causes issues. This might not be a problem now but an update could break this. Like you said, this should be ideally upstream and let us pick, but that is hard to do.

I don't personally use the web ui and choose to just use the API so this could sneak in and break people's computers.

My current stance is just that until there is more evidence it is more likely to break removing stuff, then just letting it overwrite what it needs to.

Therefore we should just leave it.
