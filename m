From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Sun, 27 Sep 2026 15:22:44 +0000
Message-ID: <565236.c5857152934@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5857152934
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply — it’s been a very busy month with a new job and constant family events.

How do we want to move forward with this? Should we park the XWayland-specific stuff for now and just go with adding the package as a straight dependency?

While the XWayland side of things does still need to be figured out, this is a proper bug fix for mouse cursor sizes within XWayland windows. We could probably do a follow-up for the XWayland-specific parts, as they’ll likely be needed for other things as well.
