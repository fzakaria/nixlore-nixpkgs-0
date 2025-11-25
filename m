From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle: does not respect JAVA_HOME
Date: Tue, 25 Nov 2025 15:51:58 +0000
Message-ID: <453296.c3576343050@nixpkgs.nixlore.dev>
In-Reply-To: <453296@nixpkgs.nixlore.dev>
References: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3576343050
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my proposal (as the author of the PR in question, #449037) is that we support this because it probably doesn't break anything and works like the upstream Gradle wrapper. I see the arguments both for and against it, but if we support GRADLE_OPTS we also should support JAVA_HOME. 

(I commented over there that I haven't seen anyone use it, but that is distinct from saying no one will use it. One user even needed to create entirely new Gradle toolchain versions when we moved a toplevel attribute, which was a usecase I hadn't thought of.)

Now that the 25.11 beta is out as of last night I can do another iteration on that PR.
