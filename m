From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.8 -> 0.9.9
Date: Fri, 30 Jan 2026 07:44:56 +0000
Message-ID: <478365.c3822325169@nixpkgs.nixlore.dev>
In-Reply-To: <478365@nixpkgs.nixlore.dev>
References: <478365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478365#issuecomment-3822325169
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, author of the test here.

The test needs to start an ssh server on a random port. 

Is there anything that can be done to allow this test to pass here? Maybe using `localhost:0` instead of `127.0.0.1:0` ?

(later there are some conditional skip if `ssh` is not available for instance, but I didn't consider the case that binding to a random port might fail)
