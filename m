From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 20:09:51 +0000
Message-ID: <486972.r3752346461@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#pullrequestreview-3752346461
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs. Thanks for submitting this package. Looks pretty good! Main problem I see is reinventing the wheel in a couple places. We like to use unified machinery so that we can make changes throughout Nixpkgs when Things Happens (unannounced npm breakage and such...). Let me know what you think. 

One thing not mentioned is if you do go the hook route is to add `npmPackFlags = [ "--ignore-scripts" ];`
