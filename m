From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ausweisapp: 2.6.2 -> 2.6.3
Date: Tue, 24 Nov 2026 15:14:24 +0000
Message-ID: <592401.r6041942616@nixpkgs.nixlore.dev>
In-Reply-To: <592401@nixpkgs.nixlore.dev>
References: <592401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592401#pullrequestreview-6041942616
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The app fails to load for me.

Probably related to the following log output:
```
securestorage 2026.11.24 16:07:37.586 974592   SecureStorage::load(secure_storage/SecureStorage.cpp:170)                  : Try locations: QList("", ":/config.json")
securestorage 2026.11.24 16:07:37.586 974592   SecureStorage::loadFile(secure_storage/SecureStorage.cpp:137)              : Load SecureStorage: ":/config.json"
securestorage 2026.11.24 16:07:37.586 974592 C SecureStorage::loadFile(secure_storage/SecureStorage.cpp:142)              : SecureStorage not found
init          2026.11.24 16:07:37.587 974592 C AppController::start(core/AppController.cpp:126)                           : SecureStorage not valid
init          2026.11.24 16:07:37.587 974592 C AppController::start(core/AppController.cpp:115)                           : Cannot start application controller, exit application
```

I will do some further tests in the next days.
