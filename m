From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 19:45:34 +0000
Message-ID: <470684.c3657315035@nixpkgs.nixlore.dev>
In-Reply-To: <470684@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#issuecomment-3657315035
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Prince213 for your review. I think most parts are done now (maintainer will be added after rebase). Regarding the questions from https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package I'd say:
- rtl_wmbus is used somewhat widely in the community of people who want to read wmbus-data. This is of course a rather small group, given the adoption and hardware requirements needed.
- the license is given at the end of the repos README.md and is a BSD Clause 2 license.
- as stated above, it probably won't be used by too many people, however it is soft-required for wmbusmeters (see #470414), which could gather a wider adoption. wmbusmeters is to my knowledge the primary tool to read wmbus-data and send it e.g. to MQTT.
- rtl_wmbus is not quite active maintained (last commit 4 years ago), but as stated above there are probably not too many alternatives in this niche. Also note that rtl_wmbus is far from security relevancy.
- I'd maintain and use this package

I'm fairly new here so my mileage could be off and if rtl_wmbus should not be added to nixpkgs, this PR can happily be closed. I primarly opted to publish the work I did in case someone would need it later.
