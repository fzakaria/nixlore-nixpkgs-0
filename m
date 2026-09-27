From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 367 -> 368
Date: Sun, 27 Sep 2026 11:25:31 +0000
Message-ID: <567437.c5855403278@nixpkgs.nixlore.dev>
In-Reply-To: <567437@nixpkgs.nixlore.dev>
References: <567437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567437#issuecomment-5855403278
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andre4ik3 i think we should backport cockpit, cockpit-files and cockpit-machines
i was making a pr yesterday but got pinged by rynantm bot since it updated the pr and canceled my submission 

cockpit, cockpit-files and cockpit-machine have CVEs that are still present in the 26.05 release
idk if we should also backport cockpit-podman just for the sake of keeping the plugins at the same pace
