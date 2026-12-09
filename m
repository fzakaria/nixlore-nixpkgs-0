From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Wed, 09 Dec 2026 18:28:23 +0000
Message-ID: <597271.c7561581392@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#issuecomment-7561581392
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This technically has some breaking stuff, so I do think that release notes are needed.

Ok, I added a release note. Out of curiosity though, what do you think is breaking?

> Also, I'd still like to see some asserts, but if you don't want them, that's alright I suppose.

So far almost every package update I handled would have required updating the module. The update to 0.11.0 would require removing any requirement for the `LIVEKIT_FULL_ACCESS_HOMESERVERS` and adding ones for `LIVEKIT_HS_SERVER_NAME` and ((`LIVEKIT_AS_TOKEN` and `LIVEKIT_HS_TOKEN`) or `LIVEKIT_AS_REGISTRATION_FILE`) variable. This is more complexity than I want to re-encode in the module, especially with how frequently things change.
