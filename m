From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Wed, 15 Oct 2025 14:14:09 +0000
Message-ID: <441841.c3406657189@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#issuecomment-3406657189
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw ComfyUI Manager uses https://registry.comfy.org/ and wrote a little script to take the nodes and sort by top installed nodes.
Turns out ComfyUI-GGUF isn't even in the top 10 currently, it's 14th.


Here's the first 15
```json
[
  {
    "name": "ComfyUI-KJNodes",
    "total_install": 1486151,
    "github_stars": 1835,
    "status": "active",
    "latest_version": "1.1.7",
    "description": "Various quality of life -nodes for ComfyUI, mostly just visual stuff to improve usability.",
    "publisher_id": "kijai"
  },
  {
    "name": "rgthree-comfy",
    "total_install": 1325037,
    "github_stars": 2301,
    "status": "active",
    "latest_version": "1.0.2510052058",
    "description": "Making ComfyUI more comfortable.",
    "publisher_id": "rgthree"
  },
  {
    "name": "ComfyUI-Easy-Use",
    "total_install": 1285546,
    "github_stars": 1984,
    "status": "active",
    "latest_version": "1.3.4",
    "description": "To enhance the usability of ComfyUI, optimizations and integrations have been implemented for several commonly used nodes.",
    "publisher_id": "yolain"
  },
  {
    "name": "ComfyUI Impact Pack",
    "total_install": 1258247,
    "github_stars": 2723,
    "status": "active",
    "latest_version": "8.25.1",
    "description": "This node pack offers various detector nodes and detailer nodes that allow you to configure a workflow that automatically enhances facial details. And provide iterative upscaler.",
    "publisher_id": "drltdata"
  },
  {
    "name": "ComfyUI-VideoHelperSuite",
    "total_install": 1245433,
    "github_stars": 1246,
    "status": "active",
    "latest_version": "1.7.7",
    "description": "Nodes related to video workflows",
    "publisher_id": "kosinkadink"
  },
  {
    "name": "ComfyUI_essentials",
    "total_install": 1155765,
    "github_stars": 961,
    "status": "active",
    "latest_version": "1.1.0",
    "description": "Essential nodes that are weirdly missing from ComfyUI core. With few exceptions they are new features and not commodities.",
    "publisher_id": "matteo"
  },
  {
    "name": "ComfyUI-Custom-Scripts",
    "total_install": 1083650,
    "github_stars": 2732,
    "status": "active",
    "latest_version": "1.2.5",
    "description": "Enhancements & experiments for ComfyUI, mostly focusing on UI features",
    "publisher_id": "pythongosssss"
  },
  {
    "name": "comfyui_controlnet_aux",
    "total_install": 1024043,
    "github_stars": 3456,
    "status": "active",
    "latest_version": "1.1.2",
    "description": "Plug-and-play ComfyUI node sets for making ControlNet hint images",
    "publisher_id": "fannovel16"
  },
  {
    "name": "ComfyUI Impact Subpack",
    "total_install": 883943,
    "github_stars": 263,
    "status": "active",
    "latest_version": "1.3.5",
    "description": "This node pack provides nodes that complement the Impact Pack, such as the UltralyticsDetectorProvider.",
    "publisher_id": "drltdata"
  },
  {
    "name": "CG Use Everywhere",
    "total_install": 857972,
    "github_stars": 809,
    "status": "pending",
    "latest_version": "7.3.0",
    "description": "A set of nodes that allow data to be 'broadcast' to some or all unconnected inputs. Greatly reduces link spaghetti.",
    "publisher_id": "chrisgoringe"
  },
  {
    "name": "ComfyUI_LayerStyle",
    "total_install": 758234,
    "github_stars": 2617,
    "status": "pending",
    "latest_version": "1.0.90",
    "description": "A set of nodes for ComfyUI it generate image like Adobe Photoshop's Layer Style. the Drop Shadow is first completed node, and follow-up work is in progress.",
    "publisher_id": "chflame163"
  },
  {
    "name": "ComfyUI-WanVideoWrapper",
    "total_install": 738119,
    "github_stars": 4802,
    "status": "active",
    "latest_version": "1.3.6",
    "description": "ComfyUI wrapper nodes for WanVideo",
    "publisher_id": "kijai"
  },
  {
    "name": "ComfyUI-Florence2",
    "total_install": 729654,
    "github_stars": 1457,
    "status": "active",
    "latest_version": "1.0.6",
    "description": "Nodes to use Florence2 VLM for image vision tasks: object detection, captioning, segmentation and ocr",
    "publisher_id": "kijai"
  },
  {
    "name": "ComfyUI-GGUF",
    "total_install": 709519,
    "github_stars": 2645,
    "status": "active",
    "latest_version": "1.1.4",
    "description": "GGUF Quantization support for native ComfyUI models.",
    "publisher_id": "city96"
  },
  {
    "name": "ComfyUI-Frame-Interpolation",
    "total_install": 683387,
    "github_stars": 835,
    "status": "active",
    "latest_version": "1.0.7",
    "description": "A custom node suite for Video Frame Interpolation in ComfyUI",
    "publisher_id": "fannovel16"
  },
  # ...
]
```
