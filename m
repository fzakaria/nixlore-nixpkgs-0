From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Wed, 19 Aug 2026 04:19:08 +0000
Message-ID: <507097.c5337477866@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#issuecomment-5337477866
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this module and package, I have been using it in my server to monitor all my podman containers but I had to do some modifications to allow the exporter run as another user, since most of the containers that I run with podman are rootless, so it would be great to have an option to allow the exporter run as another user ;3
