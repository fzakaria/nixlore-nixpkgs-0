From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking issue] Removing python2 leftovers
Date: Wed, 14 Jan 2026 03:59:21 +0000
Message-ID: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [Python2 has been marked EOL 6 years ago](https://www.python.org/doc/sunset-python-2).

## Milestones

### Previous work

- [x] **First python3 migration**
  - [x] #101964
  - [x] #148779
- [x] **Isolate python2**
  - [x] #155185
  - [x] #248866
- [x] **Depreciate**
  - [x] #201859
  - [x] #348583

### Packages depending on python 2

- [x] `ecryptfs`
  - [x] #84515
  - [x] #479934
- [x] `gem-config (ruby-modules)`
  - [x] #202967
  - [x] #479932
- [x] `gimp2`
  - [x] #67576
  - [x] #203395
  - [x] #479956
- [x] `resholve`
  - [x] #205387

### `python2-modules`

- [x] #479915
- [x] #479971
- [x] move remaining packages to `resholve`
- [x] remove top-level `python2-packages`

### `python2`

- [x] drop `buildPython{Package,Application}`
- [x] drop python2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479927
