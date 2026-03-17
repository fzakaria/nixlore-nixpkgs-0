From: "aurelleb" <aurelleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.20.5 -> 0.20.7
Date: Tue, 17 Mar 2026 11:41:55 +0000
Message-ID: <500547.c4074355431@nixpkgs.nixlore.dev>
In-Reply-To: <500547@nixpkgs.nixlore.dev>
References: <500547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500547#issuecomment-4074355431
X-GitHub-Login: aurelleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author here, just to clarify:

- every user is notified that telemetry is enabled at startup, there is literally a dedicated news item for it in the launcher (unless you disable telemetry from the get go, it won't show). Saying the user is unaware of it unless the setting is found is not true. There are also logs but I don't expect most users to read them. This links to the [documentation](https://docs.vicinae.com/telemetry) where all details are provided.

https://github.com/user-attachments/assets/6de5d8c0-a8e7-4743-9c12-607c3b699466

- yes it is a strong opt-out because I want to get this data as it's going (has already been) to be very helpful improving the software further. I believe that's a reasonable trade-off for what you are getting, and you are also getting a way to opt-out AND delete your user id attached data with one command if you really want.
- Each packager is free to change the default to opt-in. Just be aware that this means users on that package won't be represented in telemetry data, which may affect how well I can prioritize issues specific to that packaging method

Nonetheless thanks for the packaging work.
