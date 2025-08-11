From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Mon, 11 Aug 2025 16:08:27 +0000
Message-ID: <432544.r3106555288@nixpkgs.nixlore.dev>
In-Reply-To: <432544@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#pullrequestreview-3106555288
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please see [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). I would expect this to be only one or two commits. Maybe one for fixing the updateScript and another for the upgrade.

This also does not work as-is.

x86_64-linux
```
elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz-x86_64-linux> trying https://github.com/WhatsApp/erlang-language-platform/releases/download/2025-04-02/elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz
elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz-x86_64-linux>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz-x86_64-linux>                                  Dload  Upload   Total   Spent    Left  Speed
elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz-x86_64-linux>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
elp-linux-x86_64-unknown-linux-gnu-otp-27.3.tar.gz-x86_64-linux> curl: (22) The requested URL returned error: 404
```

aarch64-darwin
```
elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz> trying https://github.com/WhatsApp/erlang-language-platform/releases/download/2025-04-02/elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz
elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
elp-macos-aarch64-apple-darwin-otp-27.3.tar.gz> curl: (22) The requested URL returned error: 404
```
