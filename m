From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2: update packages
Date: Mon, 04 May 2026 18:55:31 +0000
Message-ID: <506616.c4373664037@nixpkgs.nixlore.dev>
In-Reply-To: <506616@nixpkgs.nixlore.dev>
References: <506616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506616#issuecomment-4373664037
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thammachart Sorry for the late response but I think that was probably just a transient CI/ofborg problem, since both the RKE2 packages and tests are only defined to be buildable with linux and I'm pretty sure there's no way to define `platforms` for `passthru.tests`. Everything also seems to be fine after the recent force-pushes AFAICT
