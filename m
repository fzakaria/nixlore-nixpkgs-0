From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-java: 3.5.11 -> 4.0.0
Date: Wed, 11 Nov 2026 14:31:01 +0000
Message-ID: <586242.c6798563689@nixpkgs.nixlore.dev>
In-Reply-To: <586242@nixpkgs.nixlore.dev>
References: <586242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586242#issuecomment-6798563689
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR cannot be merged until 26.11 is released ([feature freeze](https://github.com/NixOS/nixpkgs/issues/567567)), as it introduces [some major breaking changes](https://mariadb.com/docs/release-notes/connectors/java/4.0/4.0.0):

* Java 17 is the minimum runtime - [CONJ-1361](https://jira.mariadb.org/browse/CONJ-1361)
* TLS enabled by default - [CONJ-1321](https://jira.mariadb.org/browse/CONJ-1321)
