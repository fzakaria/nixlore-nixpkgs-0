From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:34:33 +0000
Message-ID: <560397.c6990848272@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6990848272
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also cannot get the package to build. A missing dep seems to be the problem:
```
* What went wrong:
Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '6.7.13'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.7.13')
  Searched in the following repositories:
    Gradle Central Plugin Repository
```
