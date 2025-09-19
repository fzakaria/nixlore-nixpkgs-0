From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miniflux: 2.2.12 -> 2.2.13
Date: Fri, 19 Sep 2025 15:13:33 +0000
Message-ID: <444352.c3312592431@nixpkgs.nixlore.dev>
In-Reply-To: <444352@nixpkgs.nixlore.dev>
References: <444352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444352#issuecomment-3312592431
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to try and fix or skip the apparmor test in this PR? Or trust that the rest of the test was successful enough?

I don't know nearly enough about `apparmor` to be able to tell whether my rather primitive approach is even a good idea.
As such, I prefer if someone else like https://github.com/NixOS/nixpkgs/pull/443744#issuecomment-3303395290 would do it instead.

I don't think very highly of `apparmor` in nixpkgs, and this instance of breaking certainly won't help with that, but that's nothing new.

With the `apparmor` bits commented out of the VM test, things pass as intended. 

Edit: Content shifted and I misclicked. Whoops.

Either way, I would merge this as is, with the test failing, monitor whether an `apparmor` fix evolves within the next week and then maybe reconsider some of this.
