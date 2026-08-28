From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] jitsi-meet: 1.0.8792 -> 1.0.9365
Date: Fri, 28 Aug 2026 21:28:25 +0000
Message-ID: <557515.c5457950114@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515#issuecomment-5457950114
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
NIXPKGS_ALLOW_INSECURE=1 nom build --impure .#jitsi-meet .#jitsi-meet-prosody .#jicofo .#jitsi-videobridge .#jibri .#jigasi .#nixosTests.jitsi-meet .#nixosTests.jibri .#nixosTests.prosody .#nixosTests.prosody-mysql
```
