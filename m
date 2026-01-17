From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sat, 17 Jan 2026 20:41:54 +0000
Message-ID: <481126.c3764318082@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3764318082
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following:
- Reverting commit df13d633589ca57d36ff102790f05958dae67d79. After that, Redmine 6.0.7 fails as 6.0.8 described above.
- Rolling nixpkgs back from d4fa45dc2d4d32c10cb7c6b530a6b4b7d2429442 to 2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a (version were redmine worked for me before update). Redmine fails with that commit too.

So it seems that some state was corrupted. I have very little knowledge about Ruby. Is there some cache or anything I can delete or update manually to try to resolve the problem?
