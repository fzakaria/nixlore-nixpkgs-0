From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Mon, 01 Sep 2025 18:44:47 +0000
Message-ID: <435587.c3243089285@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3243089285
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I guess that's my point in the end. I think that, during the installation of other applications (e.g. chromium) the oom-killer is turned on for those apps by creating a cgroup which *is* subject to the oom-killer and putting them into that cgroup. I guess that the NixOS install of firefox should do something similar to what the chromium install does? I'm not sure about what is the right way to do that. 

Note, in the log I attached to this bug above, the oom-killer is working on chromium and I have done nothing special to the configuration to make it happen.
