From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven_4: init at 4.0.0-rc5
Date: Tue, 26 May 2026 01:34:36 +0000
Message-ID: <516100.r4359752068@nixpkgs.nixlore.dev>
In-Reply-To: <516100@nixpkgs.nixlore.dev>
References: <516100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516100#pullrequestreview-4359752068
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Should we add a `jdk_headless` argument, so that the JDK used can be overridden?

I needed JDK 25 in my test build using `maven_4.buildMavenPackage` and I was able to override the JDK using the `mvnJdk` parameter. So no problem for this use case.

But there are other cases (e.g. adding `maven_4` via home-manager) where one might want to update the JDK version in the package itself and I don't think that will work for `maven_4`.

Approved, otherwise.

Also, as this is a new package, we might also consider making JDK 25 the default.
