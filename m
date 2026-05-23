From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:36:24 +0000
Message-ID: <522094.r4351430758@nixpkgs.nixlore.dev>
In-Reply-To: <522094@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#pullrequestreview-4351430758
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few notes:

- It would be great if we could run the [upstream tests](https://github.com/OpenNerdz/tidekeeper/tree/v2026.5.17.4/TIDALDL-PY/tests). see https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages.
- Please set [`pythonImportsCheck`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonimportscheck) as this can be a useful smoke test.
- Consider adding [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) as a basic smoke test for the `tidekeeper` binary.
- Consider adding [`meta.changelog`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-changelog).
