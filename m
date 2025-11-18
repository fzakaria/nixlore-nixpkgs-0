From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle: does not respect JAVA_HOME
Date: Tue, 18 Nov 2025 17:19:41 +0000
Message-ID: <453296.c3548739738@nixpkgs.nixlore.dev>
In-Reply-To: <453296@nixpkgs.nixlore.dev>
References: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3548739738
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to set the JDKs used by the toolchains feature, you can set it using Gradle properties. If you need to use an environment variable to do so, you can use this: https://github.com/gradle/gradle/issues/33307#issuecomment-3398908869.
