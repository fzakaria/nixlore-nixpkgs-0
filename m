From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Tue, 30 Sep 2025 16:44:56 +0000
Message-ID: <441161.c3353014814@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3353014814
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio: Thanks: jeah I was thinking about the VM Test could we just make the VM test run without Gitlab ? By basically just making sure it just starts, but probably it wont cause of the registration token etc ? 

The think with the wiki is basically it just gets out of date cause its no more close to the source ... but jeah without a small VM test its kind of the same, any idea I could do a simple test without Gitlab? Maybe I just wait till the gitlab-runner service is started and active thats probably enough. I mean running CI and testing a test run is pretty huuge gigantic test and probably not worth.

Could you point me where the VM test should be placed and registered?
