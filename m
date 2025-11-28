From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-openstackclient: add octaviaclient in openstack-full
Date: Fri, 28 Nov 2025 15:30:46 +0000
Message-ID: <465965.c3589725678@nixpkgs.nixlore.dev>
In-Reply-To: <465965@nixpkgs.nixlore.dev>
References: <465965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465965#issuecomment-3589725678
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
❯ openstack loadbalancer amphora list --status ERROR

Could not load 'baremetal_create': No module named 'rpds.rpds'
+--------------------------------------+--------------------------------------+--------+--------+---------------+----------------+
| id                                   | loadbalancer_id                      | status | role   | lb_network_ip | ha_ip          |
+--------------------------------------+--------------------------------------+--------+--------+---------------+----------------+
| 2343430b-5af4-4801-8974-3979b623e139 | 0b3f903f-c22e-4385-a345-b8fd4bf5438b | ERROR  | MASTER | 10.58.75.80   | 192.168.130.46 |
| b42cadaf-b403-43d6-94d9-c8ed91a41c80 | 0b3f903f-c22e-4385-a345-b8fd4bf5438b | ERROR  | BACKUP | 10.58.74.234  | 192.168.130.46 |
| bf95ba27-e294-4851-a0f4-3923da6a9ec7 | 85556a39-124c-4fff-9c34-9ab3e92a50a1 | ERROR  | BACKUP | 10.58.74.83   | 192.168.140.76 |
| e5a4298e-9a3d-4971-9b4a-3310734c1e81 | 85556a39-124c-4fff-9c34-9ab3e92a50a1 | ERROR  | MASTER | 10.58.72.248  | 192.168.140.76 |
+--------------------------------------+--------------------------------------+--------+--------+---------------+----------------+
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465965`
Commit: `b2356314c88551e85fd7a1b5b2a97734e1fe9b5f`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- openstackclient-full
- openstackclient-full.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
