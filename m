From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: replace DynamicUser with static system user
Date: Thu, 09 Apr 2026 05:19:53 +0000
Message-ID: <508178.r4079855174@nixpkgs.nixlore.dev>
In-Reply-To: <508178@nixpkgs.nixlore.dev>
References: <508178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508178#pullrequestreview-4079855174
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> One thing I'm not sure how to handle: users with existing data in /var/lib/private/esphome will need to move it to /var/lib/esphome and chown to esphome:esphome.

Since it's a breaking change, this at least needs a mention in the release notes.

It's a shame to lose DynamicUser, and also introduce a breaking change, especially since the upstream fix might be easy if only the developers know. Is it worth raising an issue at https://github.com/esphome/esphome ?
