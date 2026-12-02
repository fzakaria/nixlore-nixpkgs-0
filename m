From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dedup `maplibre-native-qt` and `maplibre-native`
Date: Wed, 02 Dec 2026 17:28:17 +0000
Message-ID: <596718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596718
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former currently includes a vendored build of the latter.

Once my build system cleanups in `maplibre-native` are all merged (See PRs authored by @Ericson2314 in that repo: https://github.com/maplibre/maplibre-native/pulls/Ericson2314), https://github.com/maplibre/maplibre-native-qt should likewise be updated to make the vendoring optional.

At that point, Nixpkgs can be modified to make `maplibre-native` a `buildInput` to `maplibre-native-qt`, and things should just work.

CC @dotlambda @NixOS/geospatial

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596718
