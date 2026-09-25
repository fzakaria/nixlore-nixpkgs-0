From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Fri, 25 Sep 2026 20:22:11 +0000
Message-ID: <566366.c5839036114@nixpkgs.nixlore.dev>
In-Reply-To: <566366@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#issuecomment-5839036114
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame Thanks for running the review! aarch64-darwin failed due to `test_log_timestamp_timezone_local` the test runs against the America/Boise time zone and that's not picked up in the darwin sandbox so the timestamp is coming out in UTC. I went ahead and changed my `package.nix` to disable that specific test on aarch64-darwin. 

I do not have a mac to test this on unfortunately. Is there anyway you can re-run the review when you get a chance? Thank you!
