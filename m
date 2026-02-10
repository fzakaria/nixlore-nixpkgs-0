From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Tue, 10 Feb 2026 23:29:50 +0000
Message-ID: <486609.r3782149334@nixpkgs.nixlore.dev>
In-Reply-To: <486609@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#pullrequestreview-3782149334
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@pdg137 thanks for the testing and raising this change! I wasnt aware of the recent changes with the js8call project and its development.

Since development is going to happen as part of the js8call-improved community then we should just update the existing nixpkg: https://github.com/NixOS/nixpkgs/blob/80d9cbc29daddf4810f969db9c5724401857a6be/pkgs/applications/radio/js8call/default.nix At least that seems to make the most sense since its where development is going.

Im basing this on whats in the original jscall project readme: https://github.com/js8call/js8call/blob/a7ff1be0b389d287fdc56e2ea0d06962aa68127d/README.md?plain=1#L19

```
Future development is community led in the JS8Call-Improved project: https://github.com/JS8Call-improved/JS8Call-improved
```

And the js8call-improved: https://js8call-improved.com/downloads.php

```
For many years, the program was released under the name JS8Call, and development took place under the js8call organization.

With the release of version 2.4.0, two changes occurred at the same time:

    The application name was released as JS8Call-Improved
    A new development organization was created called js8call-improved

These simultaneous changes understandably caused confusion within the community.

Beginning with version 2.5.0, the application name was restored to JS8Call, which remains the official name of the software going forward. The development organization, however, continues to operate under the JS8Call-Improved name.

The official website for the JS8Call project is: js8call-improved.com
```

Let me know what you think
