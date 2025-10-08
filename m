From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozjpeg: add cmakeFlags for CMake >= 3.5
Date: Wed, 08 Oct 2025 19:30:27 +0000
Message-ID: <450028.c3382935360@nixpkgs.nixlore.dev>
In-Reply-To: <450028@nixpkgs.nixlore.dev>
References: <450028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450028#issuecomment-3382935360
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please prefer to use other approaches when possible. I was unable to post this as a review in time due to the fast self-merge.

> Reminder for everyone (especially … who opened a lot of these): Patches are preferable over the cmake flag, because patches will start failing once upstream merges and releases cmake fixes. This ensures patches won't stay in nixpkgs forever. Contrary, passing a `-DCMAKE_POLICY_VERSION_MINIMUM` flag will only hard-fail once something else breaks in unforeseen ways and will be hard to debug and likely forgotten. Please please please prefer patches, unless there is very good reason not to. I can be convinced to accept `substituteInPlace --replace-fail`, but cmake flag is probably never the best option. 

 _Originally posted by @LordGrimmauld in [#445447](https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679)_
