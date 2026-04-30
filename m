From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: consider splitting NVENC support from full cudatoolkit/cudaSupport
Date: Thu, 30 Apr 2026 02:24:27 +0000
Message-ID: <514926.c4349263054@nixpkgs.nixlore.dev>
In-Reply-To: <514926@nixpkgs.nixlore.dev>
References: <514926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514926#issuecomment-4349263054
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a while ago, we had to add the toolkit to the package to fix some error but I'm pretty sure WiVRn doesn't actually need it. That issue might be fixed though, or there could be a different solution so we may be able to just remove it instead of adding another package option. I'll do some testing and see what happens
