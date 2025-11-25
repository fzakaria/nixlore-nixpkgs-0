From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle: does not respect JAVA_HOME
Date: Tue, 25 Nov 2025 17:59:19 +0000
Message-ID: <453296.c3576856384@nixpkgs.nixlore.dev>
In-Reply-To: <453296@nixpkgs.nixlore.dev>
References: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3576856384
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we support GRADLE_OPTS we also should support JAVA_HOME.

I agree with that statement. From my limited experience in nixpkgs, every change (that is not strictly necessary) we make to the way upstream projects are intended to behave ends up becoming a problem sooner or later.

If we can make it work without overriding JAVA_HOME, I think that is the way to go.

Also, I think we can now move this conversation to the PR so that every message that's relevant is in the same thread.
