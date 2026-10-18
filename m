From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Sun, 18 Oct 2026 16:36:01 +0000
Message-ID: <507097.c6252374344@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#issuecomment-6252374344
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this module and package, I have been using it in my server to monitor all my podman containers but I had to do some modifications to allow the exporter run as another user, since most of the containers that I run with podman are rootless, so it would be great to have an option to allow the exporter run as another user ;3

Sorry for the late response, thank you for testing this package.

Could you expand a bit on what you needed to change to get it working with rootless podman? Does it just need `serviceConfig.User` or is a systemd user service required? If it is non-trivial than maybe a second PR would also be a viable option (to make review easier).
