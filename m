From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Fri, 21 Aug 2026 04:58:39 +0000
Message-ID: <553383.r4989759124@nixpkgs.nixlore.dev>
In-Reply-To: <553383@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#pullrequestreview-4989759124
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package is was not building right.
Please address changes.

FASMARM is a source overlay, not a loadable add-on, so it must be built as a separate FASM-based executable.

I would like to help co-maintain the package.

And finally please amend and fix the package commit message, it has some weird extra/squashed body lines 

```
fasmarm: init at 1.44

add me

enable the things

fmt

fmt
```
