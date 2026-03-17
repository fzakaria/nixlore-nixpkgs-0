From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.20.5 -> 0.20.7
Date: Tue, 17 Mar 2026 11:48:30 +0000
Message-ID: <500547.c4074388301@nixpkgs.nixlore.dev>
In-Reply-To: <500547@nixpkgs.nixlore.dev>
References: <500547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500547#issuecomment-4074388301
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> every user is notified that telemetry is enabled at startup, there is literally a dedicated news item for it in the launcher (unless you disable telemetry from the get go, it won't show). Saying the user is unaware of it unless the setting is found is not true. There are also logs but I don't expect most users to read them. This links to the [documentation](https://docs.vicinae.com/telemetry) where all details are provided.

Sorry, I didn't notice this. However, this doesn't mean my statement is wrong. Because the most concerning part is:

> their data can be collected without knowledge until they find relevant settings or documents

This is still true. As is in https://github.com/vicinaehq/vicinae/blob/f3dc9cb4696dda1218f00f2756cf25882fa5df9b/src/server/src/services/telemetry/telemetry-service.cpp#L28, telemetry is already sent upon first startup, which means the decision is already made before the user can respond to it. This is still very unacceptable.
