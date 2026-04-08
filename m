From: "gkaganov" <gkaganov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Wed, 08 Apr 2026 23:00:12 +0000
Message-ID: <507371.c4210245535@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4210245535
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would like to add that making this change will not make antlr unusable for users of jdk 8 - they will simply have to override the jre or the install phase, just like jdk 25 users do right now. so for consistency i think this is still the overall better default.
