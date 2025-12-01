From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Mon, 01 Dec 2025 15:08:54 +0000
Message-ID: <466847.c3597074050@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#issuecomment-3597074050
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466847`
Commit: `98a29fe905e73bc7712cc1130e38f29beb6c5fef`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- gnocchiclient (python313Packages.python-gnocchiclient)
- gnocchiclient.dist (python313Packages.python-gnocchiclient.dist)
- nixpkgs-manual
- openstackclient-full
- openstackclient-full.dist
- python312Packages.futurist
- python312Packages.futurist.dist
- python312Packages.python-gnocchiclient
- python312Packages.python-gnocchiclient.dist
- python313Packages.futurist
- python313Packages.futurist.dist
```
❯ openstack metric list --limit 5
+--------------------------------------+---------------------+-------------------------------+---------+--------------------------------------+
| id                                   | archive_policy/name | name                          | unit    | resource_id                          |
+--------------------------------------+---------------------+-------------------------------+---------+--------------------------------------+
| 000c6425-4cec-4228-9bc5-61452dce8774 | ik-medium-rate      | network.outgoing.bytes        | B       | d1c71d15-bdbf-5e5a-be14-7ec83dd43e2e |
| 0016374c-f2b6-4f1b-bfe1-20f0facbec5b | ik-medium-rate      | disk.ephemeral.size           | GB      | 191dc3d5-8e7c-4ac2-981a-c0f8270548c6 |
| 0017bf89-a393-4bc7-8531-bf153fc7a941 | ik-medium-rate      | disk.device.read.requests     | request | 5e50ed49-378f-53ff-9c0f-7cbbd3b79288 |
| 001d174d-3053-4cf7-83ce-f173d087117f | ik-medium-rate      | network.outgoing.bytes        | B       | 4487d23a-2358-5d20-9c6f-fc56d0444150 |
| 001f40e8-ad82-429e-97fd-6e35eb03a98c | ik-medium-rate      | compute.instance.booting.time | sec     | 716e748c-4acc-4b4c-8842-b2fc22bc8693 |
+--------------------------------------+---------------------+-------------------------------+---------+--------------------------------------+


❯ gnocchi resource list --limit 5
+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+--------------+-----------------------------------+
| id                         | type                       | project_id                 | user_id                    | original_resource_id       | started_at                 | ended_at                   | revision_start             | revision_end | creator                           |
+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+--------------+-----------------------------------+
| 6f3a648f-5179-422c-b538-   | swift_account              | 6f3a648f5179422cb5387892f4 | None                       | 6f3a648f5179422cb5387892f4 | 2024-10-                   | None                       | 2024-10-                   | None         | cef4cb3528e24183b4711ec31545785a: |
| 7892f4fa715e               |                            | fa715e                     |                            | fa715e                     | 02T11:47:51.351449+00:00   |                            | 02T11:47:51.351457+00:00   |              | d1860cf28a264c6c8bbf0b5468c9b9c8  |
| 1af899db-5b63-4af9-a409-   | public_ip                  | 6f3a648f5179422cb5387892f4 | None                       | 1af899db-5b63-4af9-a409-   | 2024-10-                   | None                       | 2024-10-                   | None         | cef4cb3528e24183b4711ec31545785a: |
| 90331d126308               |                            | fa715e                     |                            | 90331d126308               | 04T12:22:44.172925+00:00   |                            | 04T12:22:44.172931+00:00   |              | d1860cf28a264c6c8bbf0b5468c9b9c8  |
| db8c19f1-3ff7-5067-9f04-   | instance_network_interface | 6f3a648f5179422cb5387892f4 | 39191c7a2ec3467a8ac8ba0195 | instance-0000749b-         | 2024-10-                   | 2024-10-                   | 2024-10-                   | None         | cef4cb3528e24183b4711ec31545785a: |
| 8361b83d212e               |                            | fa715e                     | fe725c                     | c85c40ed-82ca-4264-9a6f-   | 04T12:24:07.078983+00:00   | 04T12:38:16.904690+00:00   | 04T12:38:17.799921+00:00   |              | d1860cf28a264c6c8bbf0b5468c9b9c8  |
|                            |                            |                            |                            | 2b683c1583f5-tap1af899db-  |                            |                            |                            |              |                                   |
|                            |                            |                            |                            | 5b                         |                            |                            |                            |              |                                   |
| d6ced732-df4f-53b1-930e-   | instance_disk              | 6f3a648f5179422cb5387892f4 | 39191c7a2ec3467a8ac8ba0195 | c85c40ed-82ca-4264-9a6f-   | 2024-10-                   | 2024-10-                   | 2024-10-                   | None         | cef4cb3528e24183b4711ec31545785a: |
| 9bc93b19324e               |                            | fa715e                     | fe725c                     | 2b683c1583f5-vda           | 04T12:24:07.524809+00:00   | 04T12:38:16.904690+00:00   | 04T12:38:17.826974+00:00   |              | d1860cf28a264c6c8bbf0b5468c9b9c8  |
| a79a58d1-59ae-5b6f-8b29-   | instance_disk              | 6f3a648f5179422cb5387892f4 | 39191c7a2ec3467a8ac8ba0195 | c85c40ed-82ca-4264-9a6f-   | 2024-10-                   | 2024-10-                   | 2024-10-                   | None         | cef4cb3528e24183b4711ec31545785a: |
| f12038fbb671               |                            | fa715e                     | fe725c                     | 2b683c1583f5-sda           | 04T12:24:07.540107+00:00   | 04T12:38:16.904690+00:00   | 04T12:38:17.858493+00:00   |              | d1860cf28a264c6c8bbf0b5468c9b9c8  |
+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+----------------------------+--------------+-----------------------------------+
```
